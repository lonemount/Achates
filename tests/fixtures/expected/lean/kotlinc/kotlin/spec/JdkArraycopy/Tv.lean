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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyKt#copyAll([I[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyKt#copyB([BI[BII)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyKt#copyC([CI[CII)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyKt#copyFresh([I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyKt#copyHead([I[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyKt#copyI([II[III)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyKt#copyJ([JI[JII)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyKt#copyS([SI[SII)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyKt#copyTail([J[J)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyKt#copyThenRead([B[BI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyKt#copyZ([ZI[ZII)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyKt#copyZeroAtEnd([I[I)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyKt#copyAll([I[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyKt#copyB([BI[BII)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyKt#copyC([CI[CII)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyKt#copyFresh([I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyKt#copyHead([I[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyKt#copyI([II[III)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyKt#copyJ([JI[JII)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyKt#copyS([SI[SII)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyKt#copyTail([J[J)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyKt#copyThenRead([B[BI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyKt#copyZ([ZI[ZII)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyKt#copyZeroAtEnd([I[I)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyKt#copyAll([I[I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyKt#copyAll([I[I)I" "java.lang.Math#min(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyKt#copyAll([I[I)I" "spec.JdkArraycopyKt#copyAll([I[I)I" "java.lang.Math#min(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyKt#copyAll([I[I)I" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyKt#copyAll([I[I)I" "spec.JdkArraycopyKt#copyAll([I[I)I" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyKt#copyAll([I[I)I:0" ["java.lang.Math#min(II)I", "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyKt#copyAll([I[I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyKt#copyAll([I[I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyKt#copyAll([I[I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyKt#copyAll([I[I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyKt#copyAll([I[I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyKt#copyAll([I[I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyKt#copyAll([I[I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyKt#copyAll([I[I)I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Math#min(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyKt#copyAll([I[I)I:0") "java.lang.Math#min(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyKt#copyAll([I[I)I:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyKt#copyAll([I[I)I:0") "spec.JdkArraycopyKt#copyAll([I[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyKt#copyAll([I[I)I") (achates_tv_active% "active:spec.JdkArraycopyKt#copyAll([I[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyAll([I[I)I:0") (achates_tv_active% "active:spec.JdkArraycopyKt#copyAll([I[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyAll([I[I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyKt#copyAll([I[I)I" (achates_tv_active% "active:spec.JdkArraycopyKt#copyAll([I[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyKt#copyAll([I[I)I" (achates_tv_active% "active:spec.JdkArraycopyKt#copyAll([I[I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyKt#copyAll([I[I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyKt#copyAll([I[I)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Math#min(II)I"

achates_tv_route_record _root_.Ir.doc "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyKt#copyAll([I[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyAll([I[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyAll([I[I)I:0") "java.lang.Math#min(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyAll([I[I)I:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyAll([I[I)I:0") "spec.JdkArraycopyKt#copyAll([I[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyAll([I[I)I:0") (achates_tv_active% "active:spec.JdkArraycopyKt#copyAll([I[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyAll([I[I)I:0") "spec.JdkArraycopyKt#copyAll([I[I)I"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyKt#copyAll([I[I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyKt#copyB([BI[BII)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyKt#copyB([BI[BII)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyKt#copyB([BI[BII)V" "spec.JdkArraycopyKt#copyB([BI[BII)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyKt#copyB([BI[BII)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyKt#copyB([BI[BII)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyKt#copyB([BI[BII)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyKt#copyB([BI[BII)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyKt#copyB([BI[BII)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyKt#copyB([BI[BII)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyKt#copyB([BI[BII)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyKt#copyB([BI[BII)V:0") "spec.JdkArraycopyKt#copyB([BI[BII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyKt#copyB([BI[BII)V") (achates_tv_active% "active:spec.JdkArraycopyKt#copyB([BI[BII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyB([BI[BII)V:0") (achates_tv_active% "active:spec.JdkArraycopyKt#copyB([BI[BII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyB([BI[BII)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyKt#copyB([BI[BII)V" (achates_tv_active% "active:spec.JdkArraycopyKt#copyB([BI[BII)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyKt#copyB([BI[BII)V" (achates_tv_active% "active:spec.JdkArraycopyKt#copyB([BI[BII)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyKt#copyB([BI[BII)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyKt#copyB([BI[BII)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyKt#copyB([BI[BII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyB([BI[BII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyB([BI[BII)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyB([BI[BII)V:0") "spec.JdkArraycopyKt#copyB([BI[BII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyB([BI[BII)V:0") (achates_tv_active% "active:spec.JdkArraycopyKt#copyB([BI[BII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyB([BI[BII)V:0") "spec.JdkArraycopyKt#copyB([BI[BII)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyKt#copyB([BI[BII)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyKt#copyC([CI[CII)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyKt#copyC([CI[CII)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyKt#copyC([CI[CII)V" "spec.JdkArraycopyKt#copyC([CI[CII)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyKt#copyC([CI[CII)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyKt#copyC([CI[CII)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyKt#copyC([CI[CII)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyKt#copyC([CI[CII)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyKt#copyC([CI[CII)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyKt#copyC([CI[CII)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyKt#copyC([CI[CII)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyKt#copyC([CI[CII)V:0") "spec.JdkArraycopyKt#copyC([CI[CII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyKt#copyC([CI[CII)V") (achates_tv_active% "active:spec.JdkArraycopyKt#copyC([CI[CII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyC([CI[CII)V:0") (achates_tv_active% "active:spec.JdkArraycopyKt#copyC([CI[CII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyC([CI[CII)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyKt#copyC([CI[CII)V" (achates_tv_active% "active:spec.JdkArraycopyKt#copyC([CI[CII)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyKt#copyC([CI[CII)V" (achates_tv_active% "active:spec.JdkArraycopyKt#copyC([CI[CII)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyKt#copyC([CI[CII)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyKt#copyC([CI[CII)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyKt#copyC([CI[CII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyC([CI[CII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyC([CI[CII)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyC([CI[CII)V:0") "spec.JdkArraycopyKt#copyC([CI[CII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyC([CI[CII)V:0") (achates_tv_active% "active:spec.JdkArraycopyKt#copyC([CI[CII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyC([CI[CII)V:0") "spec.JdkArraycopyKt#copyC([CI[CII)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyKt#copyC([CI[CII)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyKt#copyFresh([I)[I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyKt#copyFresh([I)[I" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyKt#copyFresh([I)[I" "spec.JdkArraycopyKt#copyFresh([I)[I" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyKt#copyFresh([I)[I:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyKt#copyFresh([I)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyKt#copyFresh([I)[I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyKt#copyFresh([I)[I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyKt#copyFresh([I)[I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyKt#copyFresh([I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyKt#copyFresh([I)[I:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyKt#copyFresh([I)[I:0") "spec.JdkArraycopyKt#copyFresh([I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyKt#copyFresh([I)[I") (achates_tv_active% "active:spec.JdkArraycopyKt#copyFresh([I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyFresh([I)[I:0") (achates_tv_active% "active:spec.JdkArraycopyKt#copyFresh([I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyFresh([I)[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyKt#copyFresh([I)[I" (achates_tv_active% "active:spec.JdkArraycopyKt#copyFresh([I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyKt#copyFresh([I)[I" (achates_tv_active% "active:spec.JdkArraycopyKt#copyFresh([I)[I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyKt#copyFresh([I)[I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyKt#copyFresh([I)[I"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyKt#copyFresh([I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyFresh([I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyFresh([I)[I:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyFresh([I)[I:0") "spec.JdkArraycopyKt#copyFresh([I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyFresh([I)[I:0") (achates_tv_active% "active:spec.JdkArraycopyKt#copyFresh([I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyFresh([I)[I:0") "spec.JdkArraycopyKt#copyFresh([I)[I"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyKt#copyFresh([I)[I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyKt#copyHead([I[I)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyKt#copyHead([I[I)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyKt#copyHead([I[I)V" "spec.JdkArraycopyKt#copyHead([I[I)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyKt#copyHead([I[I)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyKt#copyHead([I[I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyKt#copyHead([I[I)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyKt#copyHead([I[I)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyKt#copyHead([I[I)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyKt#copyHead([I[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyKt#copyHead([I[I)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyKt#copyHead([I[I)V:0") "spec.JdkArraycopyKt#copyHead([I[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyKt#copyHead([I[I)V") (achates_tv_active% "active:spec.JdkArraycopyKt#copyHead([I[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyHead([I[I)V:0") (achates_tv_active% "active:spec.JdkArraycopyKt#copyHead([I[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyHead([I[I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyKt#copyHead([I[I)V" (achates_tv_active% "active:spec.JdkArraycopyKt#copyHead([I[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyKt#copyHead([I[I)V" (achates_tv_active% "active:spec.JdkArraycopyKt#copyHead([I[I)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyKt#copyHead([I[I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyKt#copyHead([I[I)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyKt#copyHead([I[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyHead([I[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyHead([I[I)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyHead([I[I)V:0") "spec.JdkArraycopyKt#copyHead([I[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyHead([I[I)V:0") (achates_tv_active% "active:spec.JdkArraycopyKt#copyHead([I[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyHead([I[I)V:0") "spec.JdkArraycopyKt#copyHead([I[I)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyKt#copyHead([I[I)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyKt#copyI([II[III)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyKt#copyI([II[III)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyKt#copyI([II[III)V" "spec.JdkArraycopyKt#copyI([II[III)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyKt#copyI([II[III)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyKt#copyI([II[III)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyKt#copyI([II[III)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyKt#copyI([II[III)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyKt#copyI([II[III)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyKt#copyI([II[III)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyKt#copyI([II[III)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyKt#copyI([II[III)V:0") "spec.JdkArraycopyKt#copyI([II[III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyKt#copyI([II[III)V") (achates_tv_active% "active:spec.JdkArraycopyKt#copyI([II[III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyI([II[III)V:0") (achates_tv_active% "active:spec.JdkArraycopyKt#copyI([II[III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyI([II[III)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyKt#copyI([II[III)V" (achates_tv_active% "active:spec.JdkArraycopyKt#copyI([II[III)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyKt#copyI([II[III)V" (achates_tv_active% "active:spec.JdkArraycopyKt#copyI([II[III)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyKt#copyI([II[III)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyKt#copyI([II[III)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyKt#copyI([II[III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyI([II[III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyI([II[III)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyI([II[III)V:0") "spec.JdkArraycopyKt#copyI([II[III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyI([II[III)V:0") (achates_tv_active% "active:spec.JdkArraycopyKt#copyI([II[III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyI([II[III)V:0") "spec.JdkArraycopyKt#copyI([II[III)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyKt#copyI([II[III)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyKt#copyJ([JI[JII)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyKt#copyJ([JI[JII)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyKt#copyJ([JI[JII)V" "spec.JdkArraycopyKt#copyJ([JI[JII)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyKt#copyJ([JI[JII)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyKt#copyJ([JI[JII)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyKt#copyJ([JI[JII)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyKt#copyJ([JI[JII)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyKt#copyJ([JI[JII)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyKt#copyJ([JI[JII)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyKt#copyJ([JI[JII)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyKt#copyJ([JI[JII)V:0") "spec.JdkArraycopyKt#copyJ([JI[JII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyKt#copyJ([JI[JII)V") (achates_tv_active% "active:spec.JdkArraycopyKt#copyJ([JI[JII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyJ([JI[JII)V:0") (achates_tv_active% "active:spec.JdkArraycopyKt#copyJ([JI[JII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyJ([JI[JII)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyKt#copyJ([JI[JII)V" (achates_tv_active% "active:spec.JdkArraycopyKt#copyJ([JI[JII)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyKt#copyJ([JI[JII)V" (achates_tv_active% "active:spec.JdkArraycopyKt#copyJ([JI[JII)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyKt#copyJ([JI[JII)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyKt#copyJ([JI[JII)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyKt#copyJ([JI[JII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyJ([JI[JII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyJ([JI[JII)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyJ([JI[JII)V:0") "spec.JdkArraycopyKt#copyJ([JI[JII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyJ([JI[JII)V:0") (achates_tv_active% "active:spec.JdkArraycopyKt#copyJ([JI[JII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyJ([JI[JII)V:0") "spec.JdkArraycopyKt#copyJ([JI[JII)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyKt#copyJ([JI[JII)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyKt#copyS([SI[SII)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyKt#copyS([SI[SII)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyKt#copyS([SI[SII)V" "spec.JdkArraycopyKt#copyS([SI[SII)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyKt#copyS([SI[SII)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyKt#copyS([SI[SII)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyKt#copyS([SI[SII)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyKt#copyS([SI[SII)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyKt#copyS([SI[SII)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyKt#copyS([SI[SII)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyKt#copyS([SI[SII)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyKt#copyS([SI[SII)V:0") "spec.JdkArraycopyKt#copyS([SI[SII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyKt#copyS([SI[SII)V") (achates_tv_active% "active:spec.JdkArraycopyKt#copyS([SI[SII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyS([SI[SII)V:0") (achates_tv_active% "active:spec.JdkArraycopyKt#copyS([SI[SII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyS([SI[SII)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyKt#copyS([SI[SII)V" (achates_tv_active% "active:spec.JdkArraycopyKt#copyS([SI[SII)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyKt#copyS([SI[SII)V" (achates_tv_active% "active:spec.JdkArraycopyKt#copyS([SI[SII)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyKt#copyS([SI[SII)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyKt#copyS([SI[SII)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyKt#copyS([SI[SII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyS([SI[SII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyS([SI[SII)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyS([SI[SII)V:0") "spec.JdkArraycopyKt#copyS([SI[SII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyS([SI[SII)V:0") (achates_tv_active% "active:spec.JdkArraycopyKt#copyS([SI[SII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyS([SI[SII)V:0") "spec.JdkArraycopyKt#copyS([SI[SII)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyKt#copyS([SI[SII)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyKt#copyTail([J[J)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyKt#copyTail([J[J)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyKt#copyTail([J[J)V" "spec.JdkArraycopyKt#copyTail([J[J)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyKt#copyTail([J[J)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyKt#copyTail([J[J)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyKt#copyTail([J[J)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyKt#copyTail([J[J)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyKt#copyTail([J[J)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyKt#copyTail([J[J)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyKt#copyTail([J[J)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyKt#copyTail([J[J)V:0") "spec.JdkArraycopyKt#copyTail([J[J)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyKt#copyTail([J[J)V") (achates_tv_active% "active:spec.JdkArraycopyKt#copyTail([J[J)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyTail([J[J)V:0") (achates_tv_active% "active:spec.JdkArraycopyKt#copyTail([J[J)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyTail([J[J)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyKt#copyTail([J[J)V" (achates_tv_active% "active:spec.JdkArraycopyKt#copyTail([J[J)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyKt#copyTail([J[J)V" (achates_tv_active% "active:spec.JdkArraycopyKt#copyTail([J[J)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyKt#copyTail([J[J)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyKt#copyTail([J[J)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyKt#copyTail([J[J)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyTail([J[J)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyTail([J[J)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyTail([J[J)V:0") "spec.JdkArraycopyKt#copyTail([J[J)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyTail([J[J)V:0") (achates_tv_active% "active:spec.JdkArraycopyKt#copyTail([J[J)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyTail([J[J)V:0") "spec.JdkArraycopyKt#copyTail([J[J)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyKt#copyTail([J[J)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyKt#copyThenRead([B[BI)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyKt#copyThenRead([B[BI)I" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyKt#copyThenRead([B[BI)I" "spec.JdkArraycopyKt#copyThenRead([B[BI)I" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyKt#copyThenRead([B[BI)I:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyKt#copyThenRead([B[BI)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyKt#copyThenRead([B[BI)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyKt#copyThenRead([B[BI)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyKt#copyThenRead([B[BI)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyKt#copyThenRead([B[BI)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyKt#copyThenRead([B[BI)I:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyKt#copyThenRead([B[BI)I:0") "spec.JdkArraycopyKt#copyThenRead([B[BI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyKt#copyThenRead([B[BI)I") (achates_tv_active% "active:spec.JdkArraycopyKt#copyThenRead([B[BI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyThenRead([B[BI)I:0") (achates_tv_active% "active:spec.JdkArraycopyKt#copyThenRead([B[BI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyThenRead([B[BI)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyKt#copyThenRead([B[BI)I" (achates_tv_active% "active:spec.JdkArraycopyKt#copyThenRead([B[BI)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyKt#copyThenRead([B[BI)I" (achates_tv_active% "active:spec.JdkArraycopyKt#copyThenRead([B[BI)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyKt#copyThenRead([B[BI)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyKt#copyThenRead([B[BI)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyKt#copyThenRead([B[BI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyThenRead([B[BI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyThenRead([B[BI)I:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyThenRead([B[BI)I:0") "spec.JdkArraycopyKt#copyThenRead([B[BI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyThenRead([B[BI)I:0") (achates_tv_active% "active:spec.JdkArraycopyKt#copyThenRead([B[BI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyThenRead([B[BI)I:0") "spec.JdkArraycopyKt#copyThenRead([B[BI)I"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyKt#copyThenRead([B[BI)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyKt#copyZ([ZI[ZII)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyKt#copyZ([ZI[ZII)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyKt#copyZ([ZI[ZII)V" "spec.JdkArraycopyKt#copyZ([ZI[ZII)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyKt#copyZ([ZI[ZII)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyKt#copyZ([ZI[ZII)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyKt#copyZ([ZI[ZII)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyKt#copyZ([ZI[ZII)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyKt#copyZ([ZI[ZII)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyKt#copyZ([ZI[ZII)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyKt#copyZ([ZI[ZII)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyKt#copyZ([ZI[ZII)V:0") "spec.JdkArraycopyKt#copyZ([ZI[ZII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyKt#copyZ([ZI[ZII)V") (achates_tv_active% "active:spec.JdkArraycopyKt#copyZ([ZI[ZII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyZ([ZI[ZII)V:0") (achates_tv_active% "active:spec.JdkArraycopyKt#copyZ([ZI[ZII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyZ([ZI[ZII)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyKt#copyZ([ZI[ZII)V" (achates_tv_active% "active:spec.JdkArraycopyKt#copyZ([ZI[ZII)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyKt#copyZ([ZI[ZII)V" (achates_tv_active% "active:spec.JdkArraycopyKt#copyZ([ZI[ZII)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyKt#copyZ([ZI[ZII)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyKt#copyZ([ZI[ZII)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyKt#copyZ([ZI[ZII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyZ([ZI[ZII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyZ([ZI[ZII)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyZ([ZI[ZII)V:0") "spec.JdkArraycopyKt#copyZ([ZI[ZII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyZ([ZI[ZII)V:0") (achates_tv_active% "active:spec.JdkArraycopyKt#copyZ([ZI[ZII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyZ([ZI[ZII)V:0") "spec.JdkArraycopyKt#copyZ([ZI[ZII)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyKt#copyZ([ZI[ZII)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyKt#copyZeroAtEnd([I[I)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyKt#copyZeroAtEnd([I[I)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyKt#copyZeroAtEnd([I[I)V" "spec.JdkArraycopyKt#copyZeroAtEnd([I[I)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyKt#copyZeroAtEnd([I[I)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyKt#copyZeroAtEnd([I[I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyKt#copyZeroAtEnd([I[I)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyKt#copyZeroAtEnd([I[I)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyKt#copyZeroAtEnd([I[I)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyKt#copyZeroAtEnd([I[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyKt#copyZeroAtEnd([I[I)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyKt#copyZeroAtEnd([I[I)V:0") "spec.JdkArraycopyKt#copyZeroAtEnd([I[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyKt#copyZeroAtEnd([I[I)V") (achates_tv_active% "active:spec.JdkArraycopyKt#copyZeroAtEnd([I[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyZeroAtEnd([I[I)V:0") (achates_tv_active% "active:spec.JdkArraycopyKt#copyZeroAtEnd([I[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyZeroAtEnd([I[I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyKt#copyZeroAtEnd([I[I)V" (achates_tv_active% "active:spec.JdkArraycopyKt#copyZeroAtEnd([I[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyKt#copyZeroAtEnd([I[I)V" (achates_tv_active% "active:spec.JdkArraycopyKt#copyZeroAtEnd([I[I)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyKt#copyZeroAtEnd([I[I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyKt#copyZeroAtEnd([I[I)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyKt#copyZeroAtEnd([I[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyZeroAtEnd([I[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyZeroAtEnd([I[I)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyZeroAtEnd([I[I)V:0") "spec.JdkArraycopyKt#copyZeroAtEnd([I[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyZeroAtEnd([I[I)V:0") (achates_tv_active% "active:spec.JdkArraycopyKt#copyZeroAtEnd([I[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyKt#copyZeroAtEnd([I[I)V:0") "spec.JdkArraycopyKt#copyZeroAtEnd([I[I)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyKt#copyZeroAtEnd([I[I)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyKt#copyAll([I[I)I" _root_.spec.JdkArraycopyKt.copyAll

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyKt#copyB([BI[BII)V" _root_.spec.JdkArraycopyKt.copyB

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyKt#copyC([CI[CII)V" _root_.spec.JdkArraycopyKt.copyC

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyKt#copyFresh([I)[I" _root_.spec.JdkArraycopyKt.copyFresh

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyKt#copyHead([I[I)V" _root_.spec.JdkArraycopyKt.copyHead

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyKt#copyI([II[III)V" _root_.spec.JdkArraycopyKt.copyI

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyKt#copyJ([JI[JII)V" _root_.spec.JdkArraycopyKt.copyJ

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyKt#copyS([SI[SII)V" _root_.spec.JdkArraycopyKt.copyS

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyKt#copyTail([J[J)V" _root_.spec.JdkArraycopyKt.copyTail

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyKt#copyThenRead([B[BI)I" _root_.spec.JdkArraycopyKt.copyThenRead

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyKt#copyZ([ZI[ZII)V" _root_.spec.JdkArraycopyKt.copyZ

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyKt#copyZeroAtEnd([I[I)V" _root_.spec.JdkArraycopyKt.copyZeroAtEnd

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyKt#copyAll([I[I)I" _root_.spec.JdkArraycopyKt.copyAll _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyKt#copyAll([I[I)I" _root_.spec.JdkArraycopyKt.copyAll _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyKt#copyAll([I[I)I"
-- tv-kinds: call.jdk,expr.alen,expr.const,expr.load,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopyKt.copyAll.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyKt#copyAll([I[I)I" _root_.spec.JdkArraycopyKt.copyAll [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyKt#copyB([BI[BII)V" _root_.spec.JdkArraycopyKt.copyB _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyKt#copyB([BI[BII)V" _root_.spec.JdkArraycopyKt.copyB _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyKt#copyB([BI[BII)V"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.B,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopyKt.copyB.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyKt#copyB([BI[BII)V" _root_.spec.JdkArraycopyKt.copyB [2] [(.nonnull 0), (.nonnull 2), (.unshared 0), (.unshared 2), (.disjoint 0 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyKt#copyC([CI[CII)V" _root_.spec.JdkArraycopyKt.copyC _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyKt#copyC([CI[CII)V" _root_.spec.JdkArraycopyKt.copyC _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyKt#copyC([CI[CII)V"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.C,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopyKt.copyC.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyKt#copyC([CI[CII)V" _root_.spec.JdkArraycopyKt.copyC [2] [(.nonnull 0), (.nonnull 2), (.unshared 0), (.unshared 2), (.disjoint 0 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyKt#copyFresh([I)[I" _root_.spec.JdkArraycopyKt.copyFresh _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyKt#copyFresh([I)[I" _root_.spec.JdkArraycopyKt.copyFresh _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyKt#copyFresh([I)[I"
-- tv-kinds: call.jdk,expr.alen,expr.const,expr.load,expr.newarray,place.local,stmt.assign,stmt.call,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.JdkArraycopyKt.copyFresh.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyKt#copyFresh([I)[I" _root_.spec.JdkArraycopyKt.copyFresh [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyKt#copyHead([I[I)V" _root_.spec.JdkArraycopyKt.copyHead _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyKt#copyHead([I[I)V" _root_.spec.JdkArraycopyKt.copyHead _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyKt#copyHead([I[I)V"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopyKt.copyHead.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyKt#copyHead([I[I)V" _root_.spec.JdkArraycopyKt.copyHead [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyKt#copyI([II[III)V" _root_.spec.JdkArraycopyKt.copyI _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyKt#copyI([II[III)V" _root_.spec.JdkArraycopyKt.copyI _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyKt#copyI([II[III)V"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopyKt.copyI.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyKt#copyI([II[III)V" _root_.spec.JdkArraycopyKt.copyI [2] [(.nonnull 0), (.nonnull 2), (.unshared 0), (.unshared 2), (.disjoint 0 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyKt#copyJ([JI[JII)V" _root_.spec.JdkArraycopyKt.copyJ _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyKt#copyJ([JI[JII)V" _root_.spec.JdkArraycopyKt.copyJ _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyKt#copyJ([JI[JII)V"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.J,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopyKt.copyJ.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyKt#copyJ([JI[JII)V" _root_.spec.JdkArraycopyKt.copyJ [2] [(.nonnull 0), (.nonnull 2), (.unshared 0), (.unshared 2), (.disjoint 0 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyKt#copyS([SI[SII)V" _root_.spec.JdkArraycopyKt.copyS _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyKt#copyS([SI[SII)V" _root_.spec.JdkArraycopyKt.copyS _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyKt#copyS([SI[SII)V"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.S,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopyKt.copyS.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyKt#copyS([SI[SII)V" _root_.spec.JdkArraycopyKt.copyS [2] [(.nonnull 0), (.nonnull 2), (.unshared 0), (.unshared 2), (.disjoint 0 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyKt#copyTail([J[J)V" _root_.spec.JdkArraycopyKt.copyTail _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyKt#copyTail([J[J)V" _root_.spec.JdkArraycopyKt.copyTail _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyKt#copyTail([J[J)V"
-- tv-kinds: call.jdk,expr.alen,expr.binop,expr.const,expr.load,op.isub,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.J,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopyKt.copyTail.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyKt#copyTail([J[J)V" _root_.spec.JdkArraycopyKt.copyTail [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyKt#copyThenRead([B[BI)I" _root_.spec.JdkArraycopyKt.copyThenRead _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyKt#copyThenRead([B[BI)I" _root_.spec.JdkArraycopyKt.copyThenRead _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyKt#copyThenRead([B[BI)I"
-- tv-kinds: call.jdk,expr.alen,expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.call,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopyKt.copyThenRead.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyKt#copyThenRead([B[BI)I" _root_.spec.JdkArraycopyKt.copyThenRead [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyKt#copyZ([ZI[ZII)V" _root_.spec.JdkArraycopyKt.copyZ _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyKt#copyZ([ZI[ZII)V" _root_.spec.JdkArraycopyKt.copyZ _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyKt#copyZ([ZI[ZII)V"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.Z,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopyKt.copyZ.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyKt#copyZ([ZI[ZII)V" _root_.spec.JdkArraycopyKt.copyZ [2] [(.nonnull 0), (.nonnull 2), (.unshared 0), (.unshared 2), (.disjoint 0 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyKt#copyZeroAtEnd([I[I)V" _root_.spec.JdkArraycopyKt.copyZeroAtEnd _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyKt#copyZeroAtEnd([I[I)V" _root_.spec.JdkArraycopyKt.copyZeroAtEnd _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyKt#copyZeroAtEnd([I[I)V"
-- tv-kinds: call.jdk,expr.alen,expr.const,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopyKt.copyZeroAtEnd.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyKt#copyZeroAtEnd([I[I)V" _root_.spec.JdkArraycopyKt.copyZeroAtEnd [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
